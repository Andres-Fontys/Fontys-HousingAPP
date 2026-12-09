
const reportType = document.getElementById('report-type');
const category = document.getElementById('category');
const otherLabel = document.getElementById('category-other-label');
const otherInput = document.getElementById('category-other');

const categories = {
    maintenance: [
        'Plumbing',
        'Electricity',
        'Heating',
        'Furniture',
        'Other'
    ],
    roommate: [
        'Noise',
        'Cleaning',
        'Shared Spaces',
        'Roommate Conflict',
        'Other'
    ]
};

function updateOtherField() {
    const isOther = category.value === 'Other';

    otherLabel.hidden = !isOther;
    otherInput.required = isOther;

    if (!isOther) {
        otherInput.value = '';
    }
}

function updateCategories() {
    const selectedType = reportType.value;
    const options = categories[selectedType] || categories.maintenance;

    category.innerHTML =
        '<option value="" disabled selected>Choose a category</option>';

    options.forEach(name => {
        const option = document.createElement('option');
        option.value = name;
        option.textContent = name;
        category.appendChild(option);
    });

    updateOtherField();
}

reportType.addEventListener('change', updateCategories);
category.addEventListener('change', updateOtherField);

updateCategories();
